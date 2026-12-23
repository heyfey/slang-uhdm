package pkg;
   typedef enum logic [1:0] {A, B, C} s_t;
endpackage
module dut (output logic [3:0] o);
   typedef pkg::s_t r_t;
   localparam r_t [1:0] P = '{pkg::A, pkg::C};
   assign o = P;
endmodule
