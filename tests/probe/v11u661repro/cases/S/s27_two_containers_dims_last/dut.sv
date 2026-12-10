module top(input logic [3:0] k, output logic [11:0] z);
  if (1) begin : blk
    typedef struct packed {logic [3:0] f;} cell_t;
    typedef struct packed {cell_t c;} box_t;
    typedef struct packed {cell_t [1:0] e;} bag_t;
    bag_t g;
    box_t b;
    assign b = k;
    assign g = {k, k};
    assign z = {b, g};
  end
endmodule
