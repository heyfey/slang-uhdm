module top(input logic [3:0] k, output logic [3:0] z);
  if (1) begin : blk
    typedef union packed {logic [3:0] u; bit [3:0] v;} cell_t;
    typedef struct packed {cell_t c;} box_t;
    box_t b;
    assign b = k;
    assign z = b;
  end
endmodule
