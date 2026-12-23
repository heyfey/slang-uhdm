module top(output wire [7:0] o1, o2, o3);
  function automatic int vb(input int value); return (value == 1) ? 1 : $clog2(value); endfunction
  localparam W = vb(16);
  localparam X = vb(1);
  parameter Y = vb(W);
  assign o1 = vb(8);
  assign o2 = W;
  wire [vb(32)-1:0] q;
  logic [X:0] r;
  generate if (vb(4) == 2) begin : g
    wire [vb(4):0] t;
  end endgenerate
  for (genvar i = 0; i < vb(8); i++) begin : l
    wire z;
  end
  assign o3 = Y + X;
endmodule
