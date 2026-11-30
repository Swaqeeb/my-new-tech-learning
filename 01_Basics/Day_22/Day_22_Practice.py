import csv
from pathlib import Path
script_folder=Path(__file__).resolve().parent
csv_path=script_folder/"tickets.csv"
print("CSV path:", csv_path)
with open(csv_path,"w",newline="") as file:
    writer=csv.writer(file)
    writer.writerow(["TicketID","Issue","Status"])
    writer.writerow([101,"Printer Not Working","Open"])
    writer.writerow([102,"Password reset","Resolved"])
    writer.writerow([103,"VPN Not Connecting","Open"])
with open(csv_path,"r",newline="")as file:
    reader=csv.reader(file)
    next(reader)
    total_count=0
    open_count=0
    Resolve_count=0
    for row in reader:
         total_count=total_count+1
         if row[2]=="Open":
             open_count=open_count+1
         elif row[2]=="Resolved":
            Resolve_count=Resolve_count+1
         
print("Total Tickets:",total_count)
print("Open Tickets:",open_count)
print("Resloved Tickets:",Resolve_count)




