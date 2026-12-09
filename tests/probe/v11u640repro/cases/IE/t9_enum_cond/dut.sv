package pk; typedef enum logic { L0 = 1'b0, L1 = 1'b1 } pt_t; endpackage
interface itf import pk::*; #(parameter pt_t P = L1, parameter int W = 99) (); logic [W-1:0] a; endinterface
module mid import pk::*; #(parameter pt_t P = L0) (); itf #(P == L0 ? L0 : L1, 3) u [2] (); endmodule
module dut (); mid m (); endmodule
