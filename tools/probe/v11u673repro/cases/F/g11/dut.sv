module top;
  typedef int da_t[];
  typedef int db_t[];
  int r;
  initial begin
    r = 0;
    if (type(da_t) == type(db_t)) r = 1;
  end
endmodule
