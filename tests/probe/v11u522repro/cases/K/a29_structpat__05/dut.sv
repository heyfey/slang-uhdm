package pk;
   typedef struct packed { logic [3:0] addr; logic [3:0] data; } s_t;
   localparam s_t Sel = '{addr: 4'h3, data: 4'h1};
   localparam s_t Sel2 = 8'h31;
endpackage
module sub(output logic [15:0] a, b, c, d);
   localparam pk::s_t L = '{addr: 4'h2, data: 4'h7};
//    assign a = int'(pk::Sel);
//    assign b = int'(pk::Sel2);
//    assign c = int'(L);
//    assign d = 8'(pk::Sel);
endmodule
module top(output logic [15:0] a, b, c, d);
   sub u(.*);
   localparam pk::s_t L = '{addr: 4'h2, data: 4'h7};
   logic [15:0] e, f;
//    assign e = int'(pk::Sel);
   assign f = shortint'(L);
endmodule
