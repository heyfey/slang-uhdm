module top (input logic [3:0] d, output logic [3:0] q);
  always_comb begin
    struct { logic [3:0] slot[2]; logic v; } t;
    t = '{slot: '{d, ~d}, v: 1'b1};
    q = t.slot[1];
  end
endmodule
