module top(input logic [3:0] k, output logic [7:0] z);
  if (1) begin : blk
    typedef struct packed {logic [3:0] f;} cell_t;
    typedef struct packed {cell_t c;} box_t;
    typedef struct packed {struct packed {cell_t e;} in;} bag_t;
    box_t b;
    bag_t g;
    assign b = k;
    assign g = k;
    assign z = {b, g};
  end
endmodule
