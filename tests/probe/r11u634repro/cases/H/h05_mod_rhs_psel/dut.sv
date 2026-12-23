typedef struct packed { logic v; logic [2:0] tag; } cam_t;
module dut(input cam_t [1:0] c, output logic [1:0] y);
  always_comb y = c[1].tag[1:0];
endmodule
