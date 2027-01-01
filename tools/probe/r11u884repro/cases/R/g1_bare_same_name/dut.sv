interface intf;
  logic val;
endinterface
module top (output logic y);
  generate
    begin
      intf my_intf ();
      assign my_intf.val = 1'b0;
    end
  endgenerate
  generate begin
    if (1) begin
      intf my_intf ();
      assign my_intf.val = 1'b1;
    end
  end endgenerate
  assign y = 1'b0;
endmodule
