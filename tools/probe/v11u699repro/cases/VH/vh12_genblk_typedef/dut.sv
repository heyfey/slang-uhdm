module top (input logic [3:0] d, output logic [3:0] q);
  for (genvar g = 0; g < 3; g++) begin : gb
    typedef struct {
      struct { logic [3:0] a; logic c; } slot[2];
      logic v;
    } pkt_t;
    pkt_t pk;
    assign pk.slot[1].a = d + g;
  end
  assign q = gb[2].pk.slot[1].a;
endmodule
