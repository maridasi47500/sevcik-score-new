
require 'rtesseract'


class Passage < ApplicationRecord
belongs_to :passagetype, optional: true
has_one :different_signature, class_name: "Signature"
accepts_nested_attributes_for :different_signature
before_create :hey
before_update :hey
def hey
@score="

<lilypond fragment staffsize=26>
  \\key #{(different_signature.try(:mykey) or piece.key_signature).sub(" "," \\")}
  \\numericTimeSignature
  \\time #{different_signature.try(:mytime) or piece.time_signature}
  #{notes}
</lilypond>
"

p @score

wow="./public/uploads/"
hi=self.title.parameterize
p wow+hi
File.write(wow+"passage"+self.id.to_s+".html", @score)
@hey=`(cd #{wow} && lilypond-book passage#{id}.html -f html --output passage#{id})`

end
belongs_to :piece
def myscore=(uploaded_io)
File.open(Rails.root.join('public', 'uploads', uploaded_io.original_filename), 'wb') do |file|
  file.write(uploaded_io.read)
end
image = './public/uploads/'+uploaded_io.original_filename

begin
  text = RTesseract.new(image).to_s
# create a new instance of the RTesseract class , passing the image path as the parameter.
  puts text
rescue => e
  puts "Error : #{e.message}"
end
write_attribute(:description, text)
write_attribute(:myscore, uploaded_io.original_filename)
rescue => e
p "aucune image"
p e.message
end
def myscore
read_attribute(:myscore)
end

end
