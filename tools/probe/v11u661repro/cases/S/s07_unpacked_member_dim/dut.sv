module top(input logic [3:0] k, output logic [3:0] z);
  if (1) begin : blk
    typedef struct packed {logic [3:0] f;} cell_t;
    typedef struct {cell_t c [2];} box_t;
    box_t b;
    assign b.c[0] = k;
    assign b.c[1] = k;
    assign z = b.c[1];
  end
endmodule
