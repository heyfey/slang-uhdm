module sub #(parameter int K = 0) (output logic [15:0] o0);
  localparam bit [3:0][15:0] SUB = {16'd1, 16'd2, 16'd3, 16'(K)};
  function automatic bit [3:0][15:0] g(bit [3:0][15:0] s);
    return s;
  endfunction
  localparam bit [3:0][15:0] OFF = g(SUB);
  assign o0 = OFF[0];
endmodule
module dut (output logic [15:0] o0, o1, o2);
  sub #(.K(1)) u1 (.o0(o0));
  sub #(.K(2)) u2 (.o0(o1));
  sub #(.K(3)) u3 (.o0(o2));
endmodule
