module top #(parameter bit E = 1) (input logic [3:0] d, output logic [3:0] q);
  if (E) begin : g1
    typedef struct {
      struct { logic [3:0] a; logic c; } slot[2];
      logic v;
    } pkt_t;
    pkt_t pk;
    assign pk.slot[1].a = d;
    assign q = pk.slot[1].a;
  end else begin : g0
    assign q = '0;
  end
endmodule
