parameter int foo = 32'hdeadbeef;
module child(output logic signed [31:0] o);
  assign o = foo;
endmodule
module top(output logic signed [31:0] o1, output logic signed [31:0] o2);
  child c1(.o(o1));
  child c2(.o(o2));
endmodule
