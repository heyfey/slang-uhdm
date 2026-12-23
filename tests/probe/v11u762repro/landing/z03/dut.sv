package p;
  class row;
    int cells[4];
    bit marks[string];
  endclass
  class grid;
    row rows[$];
    int total;
    function void sum();
      foreach (rows[i]) begin
        row r;
        r = rows[i];
        foreach (r.cells[i]) begin
          total += r.cells[i];
          foreach (r.marks[i]) begin
            if (r.marks[i]) total++;
          end
        end
      end
    endfunction
    task mark();
      foreach (rows[k]) begin
        row r;
        r = rows[k];
        foreach (r.cells[j]) begin
          foreach (r.marks[k]) begin
            if (r.marks[k]) total += r.cells[j];
          end
        end
      end
    endtask
  endclass
endpackage
module top;
  p::grid g;
  initial g = new;
endmodule
