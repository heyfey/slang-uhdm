module inner #(parameter type A = logic, parameter type B = logic) (input A a, input B b, output A qa, output B qb);
  assign qa = a;
  assign qb = b;
endmodule
module dut(input logic [1:0] a, input logic [2:0] b, output logic [1:0] qa, output logic [2:0] qb);
  inner #(logic [1:0], logic [2:0]) i1 (.a(a), .b(b), .qa(qa), .qb(qb));
endmodule
