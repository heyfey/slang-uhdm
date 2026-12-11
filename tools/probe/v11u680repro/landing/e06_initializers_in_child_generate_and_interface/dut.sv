interface ifc;
  logic [1:0][3:0] iv = '{default: 4'h9};
endinterface
module ch #(parameter W = 4)(output logic [2*W-1:0] o);
  logic [1:0][W-1:0] cv = '{default: '1};
  logic [1:0][W-1:0] cw = '{0: 'h1, 1: 'h2};
  assign o = cv ^ cw;
endmodule
module top(output logic [7:0] o0, output logic [15:0] o1, output logic [7:0] g [0:1], output logic [7:0] f);
  ifc u();
  ch c0(.o(o0));
  ch #(.W(8)) c1(.o(o1));
  for (genvar i = 0; i < 2; i++) begin : gl
    logic [1:0][3:0] gv = '{default: 4'h6};
    assign g[i] = gv;
  end
  if (1) begin : gi
    logic [1:0][3:0] hv = '{0: 4'h7, default: 4'h8};
    assign f = hv ^ u.iv;
  end
endmodule
