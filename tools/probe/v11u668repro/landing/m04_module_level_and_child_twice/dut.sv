module child(input logic [1:0] a, output logic y);
  bit [7:0] top_m [4];
  if (1) begin : g
    bit [7:0] m [4];
    assign y = m[a][0];
  end
endmodule
module top(input logic [1:0] a, output logic y, output logic z);
  child u0(.a(a), .y(y));
  child u1(.a(~a), .y(z));
endmodule
