module top(input logic [5:0] k, output logic [5:0] z);
  if (1) begin : blk
    typedef struct packed {logic [1:0] f; logic g;} cell_t;
    typedef struct packed {cell_t [1:0] c;} box_t;
    box_t b;
    assign b = k;
    assign z = b;
  end
endmodule
