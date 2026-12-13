package q;
  typedef struct packed { int unsigned W; } in_t;
  typedef struct packed { in_t I; } cfg_t;
  localparam cfg_t DEF = '{I: '{W: 8}};
  localparam cfg_t NAR = '{I: '{W: 4}};
endpackage
interface chan #(parameter q::cfg_t C = q::DEF);
  localparam int unsigned BY = C.I.W / 4;
  logic [BY-1:0] en;
endinterface
module leaf (chan ch, output logic o);
  assign o = ^ch.en;
endmodule
module top (input logic [1:0] e, output logic [1:0] oa, output logic [2:0] og, output logic on);
  chan arr [2] ();
  for (genvar i = 0; i < 2; i++) begin : ga
    assign arr[i].en = e;
    leaf l (.ch(arr[i]), .o(oa[i]));
  end
  for (genvar k = 0; k < 3; k++) begin : gi
    chan c ();
    assign c.en = e;
    leaf l (.ch(c), .o(og[k]));
  end
  if (1) begin : gn
    chan #(.C(q::NAR)) c ();
    assign c.en = e[0];
    leaf l (.ch(c), .o(on));
  end
endmodule
