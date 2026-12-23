module top(output logic [3:0] o);
  let A = 1;
  logic [3:0] v = A();
  assign o = v;
endmodule
