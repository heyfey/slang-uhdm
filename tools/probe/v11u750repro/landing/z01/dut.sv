package pk;
  parameter logic [15:0][3:0] SBOX = {4'hC, 4'h5, 4'h6, 4'hB, 4'h9, 4'h0, 4'hA, 4'hD,
                                      4'h3, 4'hE, 4'hF, 4'h8, 4'h4, 4'h7, 4'h1, 4'h2};
  function automatic logic [7:0] sub8(logic [7:0] s, logic [15:0][3:0] box);
    logic [7:0] o;
    for (int k = 0; k < 2; k++) begin
      o[k*4 +: 4] = box[s[k*4 +: 4]];
    end
    return o;
  endfunction
  function automatic integer vbits(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
  function automatic int twice(int v);
    return v * 2;
  endfunction
endpackage
module leaf #(parameter int Depth = 12, parameter int W = 8)
  (input logic [3:0][7:0] d, input logic [7:0] e, output logic [3:0][7:0] q, output logic [7:0] r);
  function automatic int lt(int v);
    return v + 3;
  endfunction
  localparam int Aw = pk::vbits(Depth);
  localparam int Tw = pk::twice(W - 1);
  localparam int Tm = lt(W + 1);
  logic [Aw-1:0] xa;
  logic [Tw-1:0] xt;
  logic [Tm-1:0] xm;
  for (genvar i = 0; i < 4; i++) begin : g
    assign q[i] = pk::sub8(d[i], pk::SBOX);
  end
  assign r = pk::sub8(e, pk::SBOX);
  assign xa = '0;
  assign xt = '0;
  assign xm = '0;
endmodule
module top (input logic [3:0][7:0] d, input logic [7:0] e, output logic [3:0][7:0] q0, q1, output logic [7:0] r0, r1);
  leaf #(.Depth(12)) u0 (.d(d), .e(e), .q(q0), .r(r0));
  leaf #(.Depth(1), .W(4)) u1 (.d(d), .e(e), .q(q1), .r(r1));
endmodule
