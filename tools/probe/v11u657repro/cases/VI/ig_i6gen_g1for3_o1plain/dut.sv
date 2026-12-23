package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  parameter int P = 3;
endpackage
module top(output logic o);
  if (1) begin : g
    import pk::*;
    for (genvar i = 0; i < 3; i++) begin : gf
      logic [$bits(pk::alias_t)-1:0] y;
      assign y = '0;
    end
    assign o = gf[1].y[1];
  end
endmodule
