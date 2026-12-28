# Run from the repository root on macOS: ruby _tools/cards.rb
require 'yaml'
require 'json'
cards = {}
Dir['_pages/*','_publications/*.md','_talks/*.md','_teaching/*.md','_patents/*.md','_portfolio/*.md'].each do |path|
  row = YAML.load_file(path)
  next unless row.is_a?(Hash) && row['title']
  url = row['permalink'] || "/portfolio/#{File.basename(path,'.md')}/"
  key = url == '/' ? 'home' : url.split('/').reject(&:empty?).join('-').sub(/\.html$/,'')
  group = path.split('/').first
  label = {'_talks'=>'Talks','_teaching'=>'Teaching','_patents'=>'Patents','_portfolio'=>'Projects'}[group] || 'Academic profile'
  label = row['venue'] if group == '_publications'
  label += "  /  #{row['date'].to_s[0,4]}" if row['date']
  title = url == '/' ? 'Junwei Sun  孙军渭' : row['title'].gsub(/<[^>]+>/,'')
  pdf = row['paperurl'].to_s.split('/').last
  cards[url] = [key,title,label,pdf.to_s.end_with?('.pdf') ? "files/#{pdf}" : '']
end
IO.popen(['swift','-module-cache-path',File.join(ENV.fetch('TMPDIR','/tmp'),'share-modules'),'_tools/cards.swift'],'w'){|io| io.write(JSON.generate(cards.values))}
abort unless $?.success?
File.write('_data/share_cards.json',JSON.pretty_generate(cards.transform_values(&:first))+"\n")
