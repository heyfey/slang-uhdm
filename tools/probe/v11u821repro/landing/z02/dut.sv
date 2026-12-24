interface ifc #(parameter int W = 4) ();
  function automatic int f();
    int b;
    b = 3;
    return b;
  endfunction
  localparam logic [7:0] P = f();
  logic [W-1:0] s;
endinterface
module leaf #(parameter logic [7:0] A = 8'd1) (output logic [7:0] o);
  function automatic int f(int k);
    int b;
    b = k;
    return b;
  endfunction
  localparam logic [7:0] P = f(2);
  localparam logic [5:0] V = f(3);
  if (A > 0) begin : g
    localparam logic [7:0] GP = f(4);
    assign o = GP + P + V;
  end else begin : g
    assign o = P;
  end
endmodule
module top(output logic [7:0] x, output logic [7:0] y, output logic [7:0] z);
  ifc i0 ();
  ifc #(.W(8)) i1 ();
  leaf l0 (.o(x));
  leaf #(.A(8'd0)) l1 (.o(y));
  for (genvar i = 0; i < 2; i++) begin : gl
    logic [7:0] t;
    leaf #(.A(8'd7)) l (.o(t));
  end
  assign z = gl[0].t + gl[1].t;
endmodule
