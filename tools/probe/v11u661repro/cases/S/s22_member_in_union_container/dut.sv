module top(input logic [3:0] k, output logic [3:0] z);
  if (1) begin : blk
    typedef struct packed {logic [3:0] f;} cell_t;
    typedef union packed {cell_t c; logic [3:0] r;} box_t;
    box_t b;
    assign b = k;
    assign z = b.c;
  end
endmodule
