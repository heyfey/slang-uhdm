// untyped parameter, generate condition and port actual
module sub #(parameter int W = 2) (input logic [1:0] a, output logic [1:0] o);
  assign o = a;
endmodule
module dut (output logic [1:0] y, output logic [1:0] z, output logic q);
  function automatic logic [1:0] f(logic [1:0] g);
    logic [1:0] d;
    d[1] = g[0];
    d[0] = g[1];
    return d;
  endfunction
  parameter P = f(2'b10);
  localparam L = f(2'b01);
  sub u (.a(f(2'b10)), .o(z));
  generate
    if (f(2'b10) == 2'b01) begin : g1
      assign q = 1'b1;
    end else begin : g2
      assign q = 1'b0;
    end
  endgenerate
  assign y = P ^ L;
endmodule
