package pk;
   typedef logic [3:0][1:0] p_t;
   parameter p_t PD = {8'h1b};
endpackage
module sub #(parameter logic [3:0][1:0] SP = '0) (output int o);
   assign o = SP;
endmodule
module top import pk::*; (output int o);
   sub #(.SP(PD)) u (.o(o));
endmodule
