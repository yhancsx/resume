#import "typst/template.typ": resume

#show: resume.with(
  name: "Yohan Bae",
  contacts: (
    [+82 10-8937-3221],
    link("mailto:yhancsx@gmail.com")[yhancsx\@gmail.com],
    link("https://linkedin.com/in/yohan-bae")[linkedin.com/in/yohan-bae],
  ),
)

// 각 섹션 파일(typst/sections/*.typ)만 수정하면 레이아웃을 건드리지 않고 내용을 관리할 수 있습니다.
// 단일 .typ 파일로 관리하고 싶다면 이 파일 아래에 바로 내용을 작성하셔도 됩니다.

// #include "typst/sections/summary.typ"
#include "typst/sections/education.typ"
#include "typst/sections/experience.typ"
#include "typst/sections/projects.typ"
#include "typst/sections/skills.typ"
