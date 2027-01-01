module mem;
  for (genvar g = 0; g < 2; g++) begin : row
    logic [3:0] v;
    logic [3:0] arr [2];
  end
  logic [3:0] arr [2];
  logic [3:0][1:0] pv;
  typedef struct packed { logic [3:0] f; } s_t;
  s_t sa [2];
endmodule
module top #(parameter P = 0) (output logic [3:0] y);
  localparam L = 1;
  mem i_mem ();
  initial for (i_mem.row[0].v = 0; i_mem.row[1].v < 2; ) ;
  assign y = 4'h0;
endmodule
