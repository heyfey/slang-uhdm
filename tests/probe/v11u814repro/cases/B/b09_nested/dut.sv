module snk (input logic [7:0] d, output logic [7:0] q);
  assign q = 8'(d);
endmodule

module mid #(parameter int SH = 2) (output logic [7:0] q);
  localparam int K = 3;
  function automatic logic [3:0] f(input logic [3:0] a); return a; endfunction
  snk s0(.d({{2'b01, {1'b1 << 1}}, 5'b0}), .q(q));
endmodule

module top(output logic [7:0] q);
  mid #(.SH(5)) m(.q(q));
endmodule
