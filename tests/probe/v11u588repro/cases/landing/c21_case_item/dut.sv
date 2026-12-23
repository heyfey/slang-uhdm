module top;
int a[4];
int s;
logic [1:0] sel;
always_comb begin
  s = 0;
  case (sel)
    2'd0: foreach (a[i]) s = s + i;
    default: s = 1;
  endcase
end
endmodule
