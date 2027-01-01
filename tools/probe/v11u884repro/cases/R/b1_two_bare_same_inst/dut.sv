interface intf;
  logic val;
endinterface
module top;
  generate begin
    intf my_intf ();
    assign my_intf.val = 1'b0;
  end endgenerate
  generate begin
    intf my_intf ();
    assign my_intf.val = 1'b1;
  end endgenerate
endmodule
