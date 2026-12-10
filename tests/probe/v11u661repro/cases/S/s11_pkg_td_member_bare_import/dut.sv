package pk;
  typedef struct packed {logic [3:0] f;} cell_t;
endpackage
module top(input logic [3:0] k, output logic [3:0] z);
  import pk::*;
  if (1) begin : blk
    typedef struct packed {cell_t c;} box_t;
    box_t b;
    assign b = k;
    assign z = b;
  end
endmodule
