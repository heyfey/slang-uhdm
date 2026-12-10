module top(input logic [3:0] k, output logic [7:0] z);
  if (1) begin : blk
    typedef struct packed {logic [3:0] f;} cell_t;
    typedef struct packed {cell_t c;} box_t;
    box_t b0, b1;
    assign b0 = k;
    assign b1 = k;
    assign z = {b0, b1};
  end
endmodule
