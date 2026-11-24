package my_pkg;
   typedef struct packed {
      logic [3:0] addr;
   } page_addr_t;
   parameter page_addr_t Sel = '{addr: 4'b0011};
endpackage
module top(output int o, output logic [7:0] q);
   assign o = int'(my_pkg::Sel);
   assign q = logic'(my_pkg::Sel);
endmodule
