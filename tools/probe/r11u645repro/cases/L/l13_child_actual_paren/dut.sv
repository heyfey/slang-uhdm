module child(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top(output logic [3:0] o);
  let A = 1;
  child u(.i(A()), .o(o));
endmodule
