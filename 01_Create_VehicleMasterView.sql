Create View VehicleMasterView As
select
V.ID,V.MakeID ,M.Make,
V.ModelID, MM.ModelName,
V.SubModelID,SM.SubModelName,
V.BodyID,B.BodyName,
V.Vehicle_Display_Name,
V.Year,
V.DriveTypeID,DT.DriveTypeName,
V.Engine,V.Engine_Cylinders,V.Engine_CC,V.Engine_Liter_Display,
V.FuelTypeID,FT.FuelTypeName,
V.NumDoors 
from VehicleDetails V
inner join Makes M on M.MakeID = V.MakeID
inner join MakeModels MM on MM.ModelID = V.ModelID
inner join SubModels SM on SM.SubModelID = V.SubModelID
inner join Bodies B on B.BodyID = V.BodyID
inner join DriveTypes DT on DT.DriveTypeID = V.DriveTypeID
inner join FuelTypes FT on FT.FuelTypeID = V.FuelTypeID;


select * from VehicleMasterDetails;
