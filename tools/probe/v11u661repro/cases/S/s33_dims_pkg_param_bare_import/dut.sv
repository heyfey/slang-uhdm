package pk;
  localparam int N = 2;
endpackage
module top import pk::*; (input logic [7:0] k, output logic [7:0] z);
  if (1) begin : blk
    typedef struct packed {logic [3:0] f;} cell_t;
    typedef struct packed {cell_t [N-1:0] c;} box_t;
    box_t b;
    assign b = k;
    assign z = b;
  end
endmodule
