module top;
  int r;
  initial fork
    begin
      int a[$][$];
      r = a.size();
    end
  join
endmodule
