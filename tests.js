// ADD YOUR TESTS HERE. Copy one { ... } block, paste it, and edit.
// answer: position of the correct option, counting from 0 (first = 0, second = 1 ...)
// Maths goes between $ signs. Write every backslash twice: "$\\sqrt{2}$"
// minutes: time limit (0 = no limit).  code and why are optional.

const SETTINGS = {
  email: "crai77@gmail.com",   // every score is emailed here
  whatsapp: "919831688800",   // students send their score here
  sheetUrl: ""                // optional Google Sheet link, see README
};

const TESTS = [
  {
    title: "Quadratic Equations",
    subject: "Mathematics", cls: "10", board: "ICSE", minutes: 10,
    questions: [
      { q: "The roots of $x^2 - 5x + 6 = 0$ are:",
        options: ["2 and 3", "-2 and -3", "1 and 6", "-1 and 6"],
        answer: 0, why: "$(x-2)(x-3)=0$" },
      { q: "The discriminant of $x^2 + 4x + 4 = 0$ is:",
        options: ["16", "8", "0", "-16"],
        answer: 2, why: "$b^2 - 4ac = 16 - 16 = 0$" }
    ]
  },
  {
    title: "Python Basics",
    subject: "Computer Science", cls: "11", board: "CBSE", minutes: 5,
    questions: [
      { q: "What is the output?", code: "print(7 // 2, 7 % 2)",
        options: ["3.5 1", "3 1", "3 0", "4 1"], answer: 1 },
      { q: "Which of these is immutable?",
        options: ["list", "dict", "set", "tuple"], answer: 3 }
    ]
  }
];
