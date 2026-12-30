module top;
  logic [7:0] a;
  initial $my_t("x %s", $sformatf("%x", a));
endmodule
