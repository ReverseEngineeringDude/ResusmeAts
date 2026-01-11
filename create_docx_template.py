
from docx import Document

document = Document()

document.add_paragraph('{{name}}')
document.add_paragraph('{{email}} | {{phone_number}} | {{linkedin}} | {{github}}')
document.add_paragraph('')
document.add_paragraph('Summary')
document.add_paragraph('{{summary}}')
document.add_paragraph('')
document.add_paragraph('Work Experience')
document.add_paragraph('{% for exp in work_experience %}')
document.add_paragraph('{{exp.position}} | {{exp.company}}')
document.add_paragraph('{{exp.start_date}} - {{exp.end_date}}')
document.add_paragraph('{{exp.description}}')
document.add_paragraph('{% endfor %}')
document.add_paragraph('')
document.add_paragraph('Education')
document.add_paragraph('{% for edu in education %}')
document.add_paragraph('{{edu.degree}} | {{edu.school}}')
document.add_paragraph('{{edu.start_date}} - {{edu.end_date}}')
document.add_paragraph('GPA: {{edu.gpa}}')
document.add_paragraph('{% endfor %}')
document.add_paragraph('')
document.add_paragraph('Skills')
document.add_paragraph('{{skills}}')

document.save('assets/resume_template.docx')
