module sub #(
  parameter int unsigned N = 2,
  parameter int unsigned P [N-1:0][0:1] = '{default: 5}
) (input logic [0:0] i, output logic [31:0] o);
  function automatic logic [31:0] f(int k);
    return P[k][1];
  endfunction
  assign o = f(i);
endmodule
module dut (input logic [0:0] i, output logic [31:0] o1, output logic [31:0] o2, output logic [31:0] o3);
  sub #(.N(2)) u1 (.i(i), .o(o1));
  sub #(.N(3)) u2 (.i(i), .o(o2));
  sub #(.P('{default: 7})) u3 (.i(i), .o(o3));
endmodule
