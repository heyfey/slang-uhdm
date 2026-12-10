module top(input logic [3:0] k, output logic [11:0] z);
  for (genvar n = 0; n < 3; n++) begin : it
    typedef struct packed {logic [n:0] f;} cell_t;
    typedef struct packed {cell_t c;} box_t;
    box_t b;
    assign b = k[n:0];
    assign z[4*n+:4] = 4'(b);
  end
endmodule
