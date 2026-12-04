interface itf;
  if (0) begin : a
  end else begin
    if (1) begin : b
      logic w;
    end
  end
endinterface
module dut ();
  itf i();
endmodule
