module top(input logic [3:0] k, output logic [3:0] z);
  if (1) begin : blk
    typedef struct packed {logic [3:0] f;} cell_t;
    typedef struct {cell_t c; logic e;} box_t;
    box_t b;
    assign b.c = k;
    assign b.e = 1'b0;
    assign z = b.c;
  end
endmodule
