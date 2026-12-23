module dut(input int a, output int y);
  function automatic int f(int x);
    begin
      int p;
      p = x;
      begin
        int q;
        q = p;
        if (q) begin
          int r;
          r = q;
          begin
            int s;
            s = r;
            p = s;
          end
        end
      end
    end
    return x;
  endfunction
  assign y = f(a);
endmodule
