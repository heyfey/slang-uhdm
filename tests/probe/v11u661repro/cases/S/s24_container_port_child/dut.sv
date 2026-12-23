module child(input logic [3:0] a, output logic [3:0] y);
  assign y = a;
endmodule
module top(input logic [3:0] k, output logic [3:0] z);
  if (1) begin : blk
    typedef struct packed {logic [3:0] f;} cell_t;
    typedef struct packed {cell_t c;} box_t;
    box_t b;
    assign b = k;
    child u(.a(b), .y(z));
  end
endmodule
