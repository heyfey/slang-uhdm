package pk;
  parameter Q = 5;
endpackage
module top (input clk);
  localparam L = 3;
  typedef logic [L:0] nib_t;
  typedef struct packed { logic [L:0] f; bit [pk::Q:0] g; } s_t;
  nib_t n;
  s_t s;
  logic [pk::Q:0] p;
  function automatic logic [L:0] inc(input logic [L:0] v);
    return v + 1'b1;
  endfunction
  always_ff @(posedge clk) n <= inc(n);
endmodule
