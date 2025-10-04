// src/components/Farmers/FarmerRegister.jsx
import React, { useState, useEffect } from "react";
import { useDispatch } from "react-redux";
import { addFarmer, updateFarmer } from "../../features/farmers/farmerSlice";

export default function FarmerRegister({ selectedFarmer, onClose }) {
  const dispatch = useDispatch();

  const [formData, setFormData] = useState({
    name: "",
    father_name: "",
    district: "",
    tehsil: "",
    patwari_halka: "",
    village: "",
    contact_number: "",
    khasara_number: "",
    status: "active",
  });

  const [errors, setErrors] = useState({});

  // Pre-fill form with only expected fields to avoid extra fields in UI
  useEffect(() => {
    if (selectedFarmer) {
      setFormData({
        name: selectedFarmer.name || "",
        father_name: selectedFarmer.father_name || "",
        district: selectedFarmer.district || "",
        tehsil: selectedFarmer.tehsil || "",
        patwari_halka: selectedFarmer.patwari_halka || "",
        village: selectedFarmer.village || "",
        contact_number: selectedFarmer.contact_number || "",
        khasara_number: selectedFarmer.khasara_number || "",
        status: selectedFarmer.status || "active",
      });
    }
  }, [selectedFarmer]);

  const handleChange = (e) => {
    const { name, value } = e.target;
    setFormData({ ...formData, [name]: value });

    // Clear error for this field as user types
    if (errors[name]) {
      setErrors({ ...errors, [name]: "" });
    }
  };

  const handleSubmit = (e) => {
    e.preventDefault();

    // Validate all fields except status
    const newErrors = {};
    Object.entries(formData).forEach(([key, value]) => {
      if (key !== "status" && !value.trim()) {
        newErrors[key] = `${key.replace(/_/g, " ")} is required`;
      }
    });

    if (Object.keys(newErrors).length > 0) {
      setErrors(newErrors);
      return;
    }

    // Dispatch add or update action
    if (selectedFarmer) {
      dispatch(updateFarmer({ id: selectedFarmer.id, data: formData }));
    } else {
      dispatch(addFarmer(formData));
    }

    // Reset form and errors
    setFormData({
      name: "",
      father_name: "",
      district: "",
      tehsil: "",
      patwari_halka: "",
      village: "",
      contact_number: "",
      khasara_number: "",
      status: "active",
    });
    setErrors({});

    if (onClose) onClose();
  };

  return (
    <form
      onSubmit={handleSubmit}
      className="bg-white shadow-lg rounded-xl p-6 mb-6"
    >
      <h2 className="text-xl font-bold mb-4">
        {selectedFarmer ? "Update Farmer" : "Register Farmer"}
      </h2>

      <div className="grid grid-cols-2 gap-4">
        {Object.keys(formData).map((field) => {
          const isError = !!errors[field];

          if (field === "status") {
            return (
              <div key={field} className="flex flex-col">
                <select
                  name={field}
                  value={formData[field]}
                  onChange={handleChange}
                  className="border p-2 rounded-lg"
                >
                  <option value="active">Active</option>
                  <option value="inactive">Inactive</option>
                </select>
                {isError && (
                  <span className="text-red-500 text-sm">{errors[field]}</span>
                )}
              </div>
            );
          }

          return (
            <div key={field} className="flex flex-col">
              <input
                type="text"
                name={field}
                value={formData[field]}
                onChange={handleChange}
                placeholder={field
                  .replace(/_/g, " ")
                  .replace(/\b\w/g, (l) => l.toUpperCase())}
                className={`border p-2 rounded-lg ${
                  isError ? "border-red-500" : ""
                }`}
              />
              {isError && (
                <span className="text-red-500 text-sm">{errors[field]}</span>
              )}
            </div>
          );
        })}
      </div>

      <button
        type="submit"
        className="mt-4 px-4 py-2 bg-blue-600 text-white rounded-lg"
      >
        {selectedFarmer ? "Update" : "Register"}
      </button>
    </form>
  );
}
