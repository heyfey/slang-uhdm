interface intf(input logic a);
endinterface
module top;
  logic [1:0] \a+b ;
  intf ia [1:0] (.a(\a+b ));
endmodule
