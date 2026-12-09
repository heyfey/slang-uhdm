module top(input logic [3:0] b, output logic [3:0] o);
  let A = 1'b1;
  assign o = {A(), b[2:0]};
endmodule
