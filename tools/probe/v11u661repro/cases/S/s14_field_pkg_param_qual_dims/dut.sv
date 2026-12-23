package pk;
  localparam int W = 2;
endpackage
module top(input logic [3:0] k, output logic [3:0] z);
  if (1) begin : blk
    typedef struct packed {logic [pk::W-1:0] f;} cell_t;
    typedef struct packed {cell_t [1:0] c;} box_t;
    box_t b;
    assign b = k;
    assign z = b;
  end
endmodule
