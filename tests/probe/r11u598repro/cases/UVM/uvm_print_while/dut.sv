package p;
class c;
  int r;
  virtual function void f(int k);
    case (k)
      1: begin
        int cur;
        while (cur < k) begin
          cur++;
        end
      end
    endcase
  endfunction
endclass
endpackage
module top; endmodule
